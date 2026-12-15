package pk;
  parameter logic [3:0] N = 4'hA;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam logic [3:0] N = pk::N;
  function automatic logic [31:0] f(input logic [3:0] v); return v + 1; endfunction
  assign y = f(N);
endmodule
module top (input logic [31:0] a, output logic [31:0] y, output logic [31:0] y2);
  m u (.a(a), .y(y));
endmodule
