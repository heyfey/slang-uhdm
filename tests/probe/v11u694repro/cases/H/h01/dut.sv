module dut (input logic i, output logic [10:0] o);
  typedef struct packed { logic [7:0] WIDTH; logic [2:0] kind; } cfg_s;
  localparam cfg_s TBL [2] = '{'{WIDTH: 8'd10, kind: 3'b101}, '{WIDTH: 8'd20, kind: 3'b010}};
  assign o = TBL[i];
endmodule
