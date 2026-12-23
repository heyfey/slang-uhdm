package pk;
  class item_c;
    int x;
  endclass
  class user_c;
    extern function item_c get();
  endclass
  function item_c user_c::get();
    get = new;
    get.x = 1;
  endfunction
endpackage
module top;
endmodule
