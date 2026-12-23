package pk;
  typedef bit [15:0] a16_t;
  class user_c;
    a16_t a;
    a16_t b;
    function void f();
      a16_t loc;
      loc = a; b = loc;
    endfunction
  endclass
endpackage
module top import pk::*; (input a16_t ai);
  for (genvar g = 0; g < 3; g++) begin : gen
    a16_t ga;
    assign ga = ai + 16'd1;
  end
  user_c h;
endmodule
