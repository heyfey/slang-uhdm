typedef struct packed { logic [3:0] x; logic [3:0] y; } unit_t;
package pk;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pk_t;
endpackage
interface ifc (input logic clk);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } if_t;
  localparam if_t [1:0] IFP = '{'{x: 4'd1, y: 4'd2}, '{x: 4'd3, y: 4'd4}};
  logic [3:0] v;
  assign v = IFP[0].x;
endinterface
module homes import pk::*; (input logic sel, output logic [3:0] o [9]);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd2, y: 4'd3}, '{x: 4'd4, y: 4'd5}};
  localparam unit_t [1:0] UNT = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  localparam pk_t [1:0] IMP = '{'{x: 4'd1, y: 4'd1}, '{x: 4'd2, y: 4'd2}};
  localparam pk::pk_t [1:0] QUA = '{'{x: 4'd3, y: 4'd3}, '{x: 4'd4, y: 4'd4}};
  localparam pair_t ONE = '{x: 4'd7, y: 4'd8};
  logic [PKD[1].x:0] ranged;
  assign ranged = '0;
  assign o[0] = PKD[sel].x;
  assign o[1] = PKD[0].y;
  assign o[2] = UNT[sel].x;
  assign o[3] = IMP[sel].x;
  assign o[4] = QUA[sel].y;
  assign o[5] = ONE.x;
  assign o[6] = 4'(ranged);
  if (PKD[0].x == 4'd4) begin : g_true
    typedef struct packed { logic [3:0] x; logic [3:0] y; } gen_t;
    localparam gen_t [1:0] GP = '{'{x: 4'd5, y: 4'd6}, '{x: 4'd7, y: 4'd8}};
    localparam pair_t [1:0] GOUT = '{'{x: 4'd1, y: 4'd0}, '{x: 4'd0, y: 4'd1}};
    assign o[7] = GP[sel].x;
    assign o[8] = GOUT[sel].y;
  end
  function automatic logic [3:0] pick(input logic s);
    pick = PKD[s].y;
  endfunction
endmodule
module top (input logic clk, input logic sel, output logic [3:0] o [9], output logic [3:0] v);
  ifc i0 (.clk(clk));
  homes h (.sel(sel), .o(o));
  assign v = i0.v;
endmodule
