package pr;
  parameter int N = 4;
endpackage
package pk;
  localparam int unsigned NC = pr::N;
  typedef struct packed {
    logic [7:0]         a;
    logic [NC-1:0][3:0] b;
  } s_t;
  parameter s_t D = '{a: '0, b: '0};
endpackage
module child import pk::*; (output logic [7:0] o);
  assign o = 8'h1;
endmodule
module dut(output logic [7:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    child u (.o());
  end
  assign o = 8'h0;
endmodule
