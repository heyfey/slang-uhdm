package pa;
  typedef struct packed { logic [3:0] hi; logic [1:0] lo; } in_t;
  typedef struct packed { in_t x; logic v; } out_t;
  localparam in_t I0 = '{hi: 4'h9, lo: 2'b01};
  parameter out_t O0 = '{x: '{hi: 4'h3, lo: 2'b10}, v: 1'b1};
endpackage
package pb;
  typedef struct packed { logic a; logic [2:0] b; } s_t;
  localparam s_t S0 = '{a: 1'b1, b: 3'd5};
endpackage
interface bus_if;
  import pa::*;
  in_t slots [3];
  initial slots = '{default: I0};
endinterface
module y01 (input logic clk, input logic rst, output logic [6:0] o, output logic [3:0] q);
  import pa::*;
  import pb::s_t, pb::S0;
  out_t tbl [2][2];
  s_t   reg_q [4];
  bus_if bi ();
  always_ff @(posedge clk) begin
    if (rst) begin
      tbl <= '{default: O0};
      reg_q <= '{default: S0};
    end else begin
      tbl[0][1] <= '{x: I0, v: 1'b0};
      reg_q[1] <= '{a: 1'b0, b: 3'd2};
    end
  end
  assign o = tbl[0][1];
  assign q = reg_q[1];
endmodule
