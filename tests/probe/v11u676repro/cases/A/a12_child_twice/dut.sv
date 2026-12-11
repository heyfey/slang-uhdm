module ch #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    logic [7:0] v;
    always_comb begin
      v = '0;
      v[7] = x[0];
    end
    assign o = v;
  end
endmodule
module top (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  ch u0 (.x(x), .o(o));
  ch u1 (.x(~x), .o(o2));
endmodule
