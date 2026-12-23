module dut #(parameter int Depth = 8) (
  input  logic [$clog2(Depth):0] a,
  output logic [$clog2(Depth):0] b);
  localparam int PTR_WIDTH = $clog2(Depth) + 1;
  function automatic [PTR_WIDTH-1:0] f(input [PTR_WIDTH-1:0] x);
    f = x;
  endfunction
  assign b = f(a);
endmodule
