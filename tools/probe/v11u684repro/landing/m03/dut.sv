package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter LV = 4'h5;
  localparam logic [3:0] TV = 4'h9;
  parameter st_t RV = '{hi: 4'h3, lo: LV};
  parameter st_t TW = '{lo: TV, hi: LV};
endpackage
module leaf #(parameter bit [7:0] R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module tyd #(parameter p::st_t R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module utd #(parameter R = 8'h0) (output logic [7:0] o);
  assign o = R;
endmodule
module asint #(parameter int R = 0) (output logic [7:0] o);
  assign o = R[7:0];
endmodule
module deflt #(parameter p::st_t R = p::RV) (output logic [7:0] o);
  assign o = R;
endmodule
module mid #(parameter bit [7:0] M = 8'h11) (output logic [7:0] o);
  leaf #(.R(M)) l (.o(o));
endmodule
module dut(output logic [7:0] o [8]);
  leaf    #(.R(p::TW)) u0 (.o(o[0]));
  leaf    #(p::RV)     u1 (.o(o[1]));
  tyd   #(.R(p::RV)) u2 (.o(o[2]));
  utd #(.R(p::RV)) u3 (.o(o[3]));
  asint   #(.R(p::RV)) u4 (.o(o[4]));
  deflt                u5 (.o(o[5]));
  deflt   #(.R(p::TW)) u6 (.o(o[6]));
  mid     #(.M(p::RV)) u7 (.o(o[7]));
endmodule
