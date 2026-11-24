package p;
  function automatic logic [1:0] f(input logic [1:0] a);
    logic [3:0] st[4];
    st[1][2] = 1'b1;
    return a ^ st[1][1:0];
  endfunction
endpackage
module dut(output wire [1:0] out);
  assign out = p::f(2'd3);
endmodule
