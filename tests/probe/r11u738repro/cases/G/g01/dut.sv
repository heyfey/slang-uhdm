package p;
  typedef enum logic [3:0] { A = 4'h6, B = 4'h9 } e_t;
  function automatic bit chk();
    bit unused_bit [((A == ~B) ? 1 : -1)];
    unused_bit = '{default: 1'b0};
    return unused_bit[0];
  endfunction
endpackage
module dut (input p::e_t x, output p::e_t o);
  assign o = x;
endmodule
