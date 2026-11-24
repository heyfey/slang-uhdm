interface bus_if;
  logic [39:0] d;
  assign d = 'h80000000;
endinterface
module top(output logic [39:0] o1, output logic [39:0] o2, output logic [39:0] o3);
  bus_if bi();
  assign o1 = bi.d;
  generate if (1) begin : g
    wire [39:0] gw;
    assign gw = 'h80000000;
    assign o2 = gw;
  end endgenerate
  assign #1 o3 = 'h80000000;
endmodule
