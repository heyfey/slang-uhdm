package p;
  class c;
    extern function mailbox #(int) gm();
  endclass
  function mailbox #(int) c::gm();
    return null;
  endfunction
endpackage
module top; endmodule
