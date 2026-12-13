package pa;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef e_t [0:2] arr_t;
endpackage
package pb;
  typedef enum logic [2:0] { B0 = 3'd1, B1 = 3'd4, B2 = 3'd6 } e_t;
  typedef e_t [3:0] arr_t;
endpackage
module leaf #(
  parameter pa::arr_t PA = '{default: pa::A1},
  parameter pb::arr_t PB = '{pb::B2, pb::B0, pb::B1, pb::B2}
) (input logic [3:0] i, output logic [3:0] o);
  assign o[0] = (PA[0] == pa::A1) ? i[0] : 1'b0;
  assign o[1] = (PB[1] == pb::B1) ? i[1] : 1'b0;
  assign o[3:2] = i[3:2];
endmodule
module mid #(
  parameter pa::arr_t PA = '{pa::A2, pa::A0, pa::A1}
) (input logic [3:0] i, output logic [3:0] o);
  leaf #(.PA(PA)) l (.i(i), .o(o));
endmodule
module top (input logic [3:0] i, output logic [3:0] o0, o1, o2);
  leaf l0 (.i(i), .o(o0));
  mid m0 (.i(i), .o(o1));
  mid #(.PA('{default: pa::A0})) m1 (.i(i), .o(o2));
endmodule
