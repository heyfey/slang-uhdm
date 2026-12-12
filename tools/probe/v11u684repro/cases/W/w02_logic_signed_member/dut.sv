package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter logic signed [3:0] SG = -4'sd2;
  localparam st_t P2 = '{hi: SG, lo: 4'h1};
endpackage
module dut import p::*; (output logic [7:0] o);
  assign o = P2;
endmodule
