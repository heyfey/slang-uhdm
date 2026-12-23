package p;
  interface class msg_if;
    typedef int len_t;
    typedef logic [15:0] crc_t;
    pure virtual function void send(len_t n, crc_t c);
  endclass
  class msg implements msg_if;
    virtual function void send(msg_if::len_t n, msg_if::crc_t c);
    endfunction
  endclass
endpackage
module user;
  import p::*;
  class wrap implements msg_if;
    virtual function void send(msg_if::len_t n, msg_if::crc_t c);
    endfunction
  endclass
  class qual implements p::msg_if;
    virtual function void send(p::msg_if::len_t n, p::msg_if::crc_t c);
    endfunction
  endclass
endmodule
module top;
  user u0 ();
  user u1 ();
endmodule
