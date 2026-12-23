package pa;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef e_t [0:2] arr_t;
endpackage
module mid #(parameter pa::arr_t PA = '{pa::A2, pa::A0, pa::A1}) (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top (input logic [3:0] i, output logic [3:0] o2);
  mid #(.PA('{default: pa::A0})) m1 (.i(i), .o(o2));
endmodule
