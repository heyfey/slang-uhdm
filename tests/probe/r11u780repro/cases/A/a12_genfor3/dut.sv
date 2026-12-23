module child #(parameter type id_t = logic, localparam type rt_t = id_t [3:0]) (input logic [15:0] a, output logic [15:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    rt_t [1:0] x;
    assign x = a;
  end
  assign o = g[0].x;
endmodule
module dut(input logic [15:0] a, output logic [15:0] o);
  child #(.id_t(logic [1:0])) u (.a(a), .o(o));
endmodule
