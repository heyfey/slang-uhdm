interface bus_if;
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2];
  always_comb begin
    m = '{default: D};
  end
endinterface
module top (output logic [2:0] o);
  bus_if bi ();
  assign o = bi.m[1];
endmodule
