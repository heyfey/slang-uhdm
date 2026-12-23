package p;
  parameter logic [7:0] W = 8'({4'h1, 4'h2});
endpackage
module dut(output logic [7:0] o);
  import p::*;
  function automatic logic [7:0] f(input logic [7:0] x);
    return x + W;
  endfunction
  assign o = f(8'd1);
endmodule
