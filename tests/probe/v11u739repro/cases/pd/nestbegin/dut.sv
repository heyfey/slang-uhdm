package pk;
  typedef logic [19:0] w20_t;
  class user_c;
    function void f();
      w20_t a;
      begin
        w20_t b;
        begin
          w20_t c;
          c = a; b = c;
        end
      end
    endfunction
  endclass
endpackage
module top;
endmodule
