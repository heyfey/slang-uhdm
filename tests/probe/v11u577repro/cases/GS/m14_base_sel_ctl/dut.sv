// The base is selected (§ procLvBaseSelTrailAtIdx140's shape; outside the arm).
module dut(input logic [7:0] a, output logic [63:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  l_t [1:0] l;
  assign l[0].ops[1].e[1] = a;
  assign q = l;
endmodule
