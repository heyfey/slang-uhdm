module prep #(parameter type T = logic) (input logic [7:0] w, output T o);
  for (genvar i = 0; i < 1; i++) begin : g
    assign o = T'(w);
  end
endmodule
module top (input logic [7:0] w, output logic [3:0] o);
  prep #(.T(logic [3:0])) u (.w(w), .o(o));
endmodule
