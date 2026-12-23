interface lnk;
  typedef struct packed { logic [3:0] tag; logic ok; } msg_t;
  msg_t box [0:2];
  msg_t cup [2];
endinterface
