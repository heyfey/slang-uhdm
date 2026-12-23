module child #(parameter logic [7:0] i = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid (input logic [3:0] d, output logic [2:1] wr);
  for (genvar i = 1; i < 3; i++) begin : g
    logic [i:0] v;
    assign v = d[i:0];
    child u (.w(v[0]), .ow(wr[i]));
  end
endmodule
module dut (input logic [3:0] d, output logic [2:1] wr);
  mid u_mid (.*);
endmodule
