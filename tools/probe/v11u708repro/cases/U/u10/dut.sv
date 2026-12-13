package pa;
  typedef logic [3:0] e_t;
  typedef e_t [1:0] row_t;
  typedef struct packed { row_t [0:1] Rows; logic [1:0] k; } cfg_t;
  localparam cfg_t C0 = '{Rows: {4'h1, 4'h2, 4'h3, 4'h4}, k: 2'b10};
endpackage
package pb;
  import pa::*;
  localparam cfg_t C1 = '{Rows: {4'h5, 4'h6, 4'h7, 4'h8}, k: 2'b01};
endpackage
interface bus #(parameter pa::cfg_t IC = pa::C0);
  logic [7:0] v [2];
  for (genvar i = 0; i < 2; i++) begin : gi
    localparam pa::row_t R = IC.Rows[i];
    assign v[i] = R;
  end
endinterface
module top import pa::*; #(parameter cfg_t MC = pb::C1) (
  output logic [7:0] a [2], output logic [7:0] b [2], output logic [7:0] c [2], output logic [7:0] d [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam row_t RA = C0.Rows[i];
    localparam row_t RB = pb::C1.Rows[i];
    localparam row_t RC = MC.Rows[i];
    localparam row_t RD = pa::C0.Rows[1 - i];
    assign a[i] = RA;
    assign b[i] = RB;
    assign c[i] = RC;
    assign d[i] = RD;
  end
  bus u0 ();
  bus #(.IC(pb::C1)) u1 ();
endmodule
