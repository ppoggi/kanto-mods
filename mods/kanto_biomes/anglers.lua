-- The three people who deal in fishing: the salesman before Mt. Moon sells the Old
-- Rod, the Fishing Guru in Vermilion gives the Good Rod, and his older brother in
-- Fuchsia trades a Seadra for a Pidgeotto.
--
-- The flags are the original ones for each rod, so a save that already has a rod is
-- not offered it again.
return function(mod)
  local PRICE = 500
  local TRADE, TRADED = "KANTO_BIOMES_SEADRA", "MOD_KANTO_BIOMES_TRADED_SEADRA"

  mod.content.map_scripts:register("MT_MOON_POKECENTER", { talk = {
    TEXT_MTMOONPOKECENTER_MAGIKARP_SALESMAN = {
      { "check_flag", "EVENT_GOT_OLD_ROD" },
      { "jump_if_true", "sold" },
      { "text_opts", { money = "choice" } },
      { "ask", "MAN: Hello, there!\nHave I got a deal\vjust for you!\f"
        .. "I'll let you have\na swell OLD ROD\vfor just ¥500!\vWhat do you say?" },
      { "jump_if_false", "declined" },
      { "check_money", PRICE },
      { "jump_if_false", "no_money" },
      -- a full bag ends the script here, before he is paid
      { "give_item", "OLD_ROD", 1, "{PLAYER} got an\nOLD ROD!" },
      { "take_money", PRICE },
      { "set_flag", "EVENT_GOT_OLD_ROD" },
      { "jump", "end" },
      { "label", "declined" },
      { "show_text", "_MtMoonPokecenterMagikarpSalesmanNoText" },
      { "jump", "end" },
      { "label", "no_money" },
      { "show_text", "_MtMoonPokecenterMagikarpSalesmanNoMoneyText" },
      { "jump", "end" },
      { "label", "sold" },
      { "show_text", "MAN: Is your OLD\nROD any good?\fWell, I don't\ngive refunds!" },
    },
  } })

  mod.content.map_scripts:register("VERMILION_OLD_ROD_HOUSE", { talk = {
    TEXT_VERMILIONOLDRODHOUSE_FISHING_GURU = {
      { "face_player" },
      { "check_flag", "EVENT_GOT_GOOD_ROD" },
      { "jump_if_true", "after" },
      { "ask", "_VermilionOldRodHouseFishingGuruDoYouLikeToFishText" },
      { "jump_if_false", "declined" },
      { "give_item", "GOOD_ROD", 1, false, "_VermilionOldRodHouseFishingGuruNoRoomText", "Get_Item1" },
      { "set_flag", "EVENT_GOT_GOOD_ROD" },
      -- his brother's words, which say "a" where his own say "an"
      { "show_text", "_FuchsiaGoodRodHouseFishingGuruReceivedGoodRodText" },
      { "show_text", "_VermilionOldRodHouseFishingGuruFishingIsAWayOfLifeText" },
      { "jump", "end" },
      { "label", "declined" },
      { "show_text", "_VermilionOldRodHouseFishingGuruThatsSoDisappointingText" },
      { "jump", "end" },
      { "label", "after" },
      { "show_text", "_VermilionOldRodHouseFishingGuruHowAreTheFishBitingText" },
    },
  } })

  -- the new Pokemon keeps the level of the one given, as in every trade
  mod.content.field:patch("trades", { [TRADE] = {
    give = "PIDGEOTTO", get = "SEADRA", dialogset = 1, nickname = "CAPTAIN",
    texts = {
      wannaTrade = "I'm the FISHING\nGURU's older\vbrother!\f"
        .. "I miss my brothers\nin VERMILION and\von ROUTE 12.\f"
        .. "It's such a long\nwalk, but a\vPIDGEOTTO could\vtake me there!\f"
        .. "Would you trade\none for my SEADRA?",
      noTrade = "Oh... I guess I'll\nwrite to them.",
      wrongMon = "That's no\nPIDGEOTTO!\fI need one to\nvisit my brothers.",
      thanks = "Thank you! I'll go\nsee my brothers!",
      afterTrade = "I had lunch with\nboth my brothers!\f"
        .. "PIDGEOTTO loves\nthe trip. How is\vmy old SEADRA?",
    },
  } })
  mod.content.map_scripts:register("FUCHSIA_GOOD_ROD_HOUSE", { talk = {
    TEXT_FUCHSIAGOODRODHOUSE_FISHING_GURU = {
      { "face_player" },
      { "trade", TRADE, TRADED },
    },
  } })
end
