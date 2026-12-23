module ch #(parameter W = 4) (input logic [15:0] a, output logic [15:0] o);
  assign o = {<<W{a}};
endmodule
module dut (input logic [15:0] a, output logic [15:0] o1, o2, o3);
  ch #(.W(2)) u1 (.a(a), .o(o1));
  ch u2 (.a(a), .o(o2));
  if (1) begin : g
    ch #(.W(8)) u3 (.a(a), .o(o3));
  end
endmodule
