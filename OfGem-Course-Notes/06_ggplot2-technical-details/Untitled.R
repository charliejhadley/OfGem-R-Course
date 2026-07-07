gss_cat %>% 
  select(partyid) %>% 
  mutate(partyid = fct_lump_n(partyid, 5)) %>% 
  count(partyid, sort = TRUE)

gss_cat %>% 
  select(partyid, marital) %>% 
  group_by(partyid, marital) %>% 
  mutate(n_party_marital = n()) %>% 
  unique() %>% 
  group_by(partyid) %>% 
  mutate(total_party = sum(n_party_marital)) %>% 
  ungroup()

