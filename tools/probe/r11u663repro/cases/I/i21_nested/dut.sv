package p;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } in_t;
  typedef struct packed { logic [3:0] hi; in_t lo; } st_t;
  parameter st_t RV = '{hi: 4'h3, lo: '{a: 2'b01, b: 2'b10}};
endpackage
module child #(parameter int unsigned R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module dut(output logic [7:0] o);
  child #(.R(p::RV)) u (.o(o));
endmodule
