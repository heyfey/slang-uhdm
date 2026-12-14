module ma #(parameter int W = 4) (input logic sel, output logic [7:0] o);
  typedef logic [W-1:0] w_t;
  typedef struct packed { w_t x; w_t y; } pair_t;
  localparam int K = 2;
  typedef struct packed { logic [K-1:0] k; } late_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  localparam late_t [1:0] LT = '{'{k: 2'd1}, '{k: 2'd2}};
  assign o = 8'(PKD[sel]) ^ 8'(LT[sel]);
endmodule
module mb (input logic sel, output logic [7:0] o);
  typedef struct packed { logic [1:0] p; logic [5:0] q; } pair_t;
  localparam pair_t [2:0] PKD = '{'{p: 2'd1, q: 6'd2}, '{p: 2'd3, q: 6'd4}, '{p: 2'd0, q: 6'd63}};
  localparam pair_t UPD [2] = '{'{p: 2'd2, q: 6'd9}, '{p: 2'd1, q: 6'd8}};
  assign o = PKD[{1'b0, sel}] ^ UPD[sel];
endmodule
module mc (input logic sel, output logic [7:0] o);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  pair_t v;
  assign v = '{x: 4'd1, y: {3'b0, sel}};
  assign o = v;
endmodule
module top (input logic sel, output logic [7:0] o [7]);
  ma a0 (.sel(sel), .o(o[0]));
  mb b0 (.sel(sel), .o(o[1]));
  ma a1 (.sel(sel), .o(o[2]));
  mb b1 (.sel(sel), .o(o[3]));
  mc c0 (.sel(sel), .o(o[4]));
  ma #(.W(8)) a2 (.sel(sel), .o(o[5]));
  mb b2 (.sel(sel), .o(o[6]));
endmodule
