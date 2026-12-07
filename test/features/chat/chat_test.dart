import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/chat/data/datasources/chat_fake_data_source.dart';
import 'package:etmam/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/chat_ui.dart';
import 'package:etmam/features/chat/presentation/cubit/chat_media_cubit.dart';
import 'package:etmam/features/chat/presentation/cubit/chats_cubit.dart';
import 'package:etmam/features/chat/presentation/cubit/conversation_cubit.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ChatRepositoryImpl repository;
  const abuFaisal = 'u-501';

  setUp(() => repository = ChatRepositoryImpl(ChatFakeDataSource(latency: Duration.zero)));

  test('CH01 lists the Figma chats with the pinned one on top and 4 unread', () async {
    final cubit = ChatsCubit(repository, searchDelay: Duration.zero);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.ready);
    expect(cubit.state.unreadTotal, 4);
    expect(cubit.state.conversations.first.user.name, 'أبو فيصل');
    expect(cubit.state.conversations.first.pinned, isTrue);
    expect(cubit.state.conversations, hasLength(4));
    expect(cubit.state.online.map((user) => user.name), contains('أم ريم'));

    await cubit.setFilter(ChatsFilter.unread);
    expect(cubit.state.conversations.every((chat) => chat.unread > 0), isTrue);
    expect(cubit.state.conversations, hasLength(3));
    await cubit.close();
  });

  test('CH01 search matches the name or the listing number', () async {
    final cubit = ChatsCubit(repository, searchDelay: Duration.zero);
    await cubit.load();
    cubit.search('#7108');
    await Future<void>.delayed(Duration.zero);
    await cubit.load(silent: true);
    expect(cubit.state.conversations.map((chat) => chat.user.name), ['عقارات الملقا']);
    await cubit.close();
  });

  test('CH03 opens the existing chat, marks it read and sends a message', () async {
    final cubit = ConversationCubit(repository, userId: abuFaisal);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.ready);
    expect(cubit.state.conversation!.id, 'c-1');
    expect(cubit.state.messages, hasLength(7));
    expect(cubit.state.isFresh, isFalse);

    expect(await cubit.sendText('  تمام  '), isTrue);
    expect(cubit.state.messages.last.text, 'تمام');
    expect(cubit.state.messages.last.status, MessageStatus.sent);
    expect(await cubit.sendText('   '), isFalse);

    final chats = ChatsCubit(repository);
    await chats.load();
    final updated = chats.state.conversations.firstWhere((chat) => chat.id == 'c-1');
    expect(updated.unread, 0);
    expect(updated.lastMessage!.text, 'تمام');
    await cubit.close();
    await chats.close();
  });

  test('CHD01 a new chat from a listing starts with its card, a welcome and quick replies', () async {
    const listing = ChatListingRef(
      id: 'p-9999',
      kind: ListingKind.sale,
      title: 'مخبز حلويات',
      number: 9999,
      country: Country.saudi,
      price: 120000,
    );
    final cubit = ConversationCubit(repository, userId: abuFaisal, listing: listing);
    await cubit.load();
    final messages = cubit.state.messages;
    expect(messages.first.kind, MessageKind.listingCard);
    expect(messages.first.listing, listing);
    expect(messages.last.autoWelcome, isTrue);
    expect(cubit.state.isFresh, isTrue);

    await cubit.sendText('الإعلان لسا متاح؟');
    expect(cubit.state.isFresh, isFalse);
    await cubit.close();
  });

  test('CH05 search finds 2 results, newest first, and moves between them', () async {
    final cubit = ConversationCubit(repository, userId: abuFaisal);
    await cubit.load();
    cubit
      ..openSearch()
      ..search('مطعم');
    final search = cubit.state.search!;
    expect(search.matches, ['c-1-m4', 'c-1-m3']);
    expect(search.current, 'c-1-m4');

    cubit.moveSearch(older: true);
    expect(cubit.state.search!.current, 'c-1-m3');
    cubit.moveSearch(older: true);
    expect(cubit.state.search!.index, 1);

    cubit.closeSearch();
    expect(cubit.state.search, isNull);
    await cubit.close();
  });

  test('CH04 pin, mute and archive update the chat and stick', () async {
    final cubit = ConversationCubit(repository, userId: abuFaisal);
    await cubit.load();

    expect(await cubit.togglePin(), isTrue);
    expect(cubit.state.conversation!.pinned, isFalse);

    expect(await cubit.mute(MuteDuration.eightHours), isTrue);
    expect(cubit.state.conversation!.isMuted(DateTime.now()), isTrue);
    expect(await cubit.mute(null), isTrue);
    expect(cubit.state.conversation!.isMuted(DateTime.now()), isFalse);

    expect(await cubit.archive(), isTrue);
    final chats = ChatsCubit(repository);
    await chats.setFilter(ChatsFilter.archived);
    expect(chats.state.conversations.map((chat) => chat.id), ['c-1']);
    await cubit.close();
    await chats.close();
  });

  test('CH10 / CH11 delete and block remove the chat from the list', () async {
    final delete = ConversationCubit(repository, userId: 'u-503');
    await delete.load();
    expect(await delete.delete(), isTrue);

    final block = ConversationCubit(repository, userId: 'u-507');
    await block.load();
    expect(await block.block(), isTrue);

    final chats = ChatsCubit(repository);
    await chats.load();
    expect(chats.state.conversations.map((chat) => chat.user.id), isNot(anyOf(contains('u-503'), contains('u-507'))));
    await delete.close();
    await block.close();
    await chats.close();
  });

  test('CH06 media has photos and links', () async {
    final cubit = ChatMediaCubit(repository, conversationId: 'c-1');
    await cubit.load();
    expect(cubit.state.media.photos, hasLength(8));
    expect(cubit.state.media.links, hasLength(2));
    cubit.selectTab(ChatMediaTab.links);
    expect(cubit.state.tab, ChatMediaTab.links);
    await cubit.close();
  });

  test('chat labels: voice duration and the price line', () {
    expect(ChatLabels.duration(42), '0:42');
    expect(ChatLabels.duration(75), '1:15');
    const listing = ChatListingRef(
      id: 'p-5732',
      kind: ListingKind.sale,
      title: 'مطعم',
      number: 5732,
      country: Country.saudi,
      price: 450000,
    );
    expect(ChatLabels.listingPriceLine(listing), startsWith('450,000'));
    expect(ChatLabels.listingPriceLine(listing), endsWith('#5732'));
  });
}
