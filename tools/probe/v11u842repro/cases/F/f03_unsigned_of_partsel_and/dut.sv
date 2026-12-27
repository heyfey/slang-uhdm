module top(input logic b, input logic [3:0] n, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  localparam logic [7:0] B = 8'h0F;
  function automatic logic [7:0] g(input logic [7:0] x);
    return x + 8'd1;
  endfunction
  assign o = $unsigned(A[3:0] & B[3:0]);
endmodule
