package q;
  typedef struct packed { logic [7:0] WIDTH; logic [2:0] kind; } cfg_s;
endpackage
interface bus_if;
  localparam q::cfg_s TBL [2] = '{'{WIDTH: 8'd10, kind: 3'b101}, '{WIDTH: 8'd20, kind: 3'b010}};
  logic [10:0] v;
  assign v = TBL[0];
endinterface
module dut (output logic [10:0] o);
  bus_if b ();
  assign o = b.v;
endmodule
