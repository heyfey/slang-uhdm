module top(output logic [31:0] o);
  function automatic int f(int a);
    return a + 3;
  endfunction
  function automatic real fr(real a);
    return a * 2.0;
  endfunction
  localparam real R = fr(1.5);
  localparam time T = f(4);
  logic [63:0] x;
  assign x = T;
  assign o = R;
endmodule
