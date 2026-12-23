interface ifc #(parameter bit EN = 1'b1) (input logic [7:0] x);
  logic [7:0] o;
  if (EN) begin : g
    logic [7:0] v;
    always_comb begin
      v = '0;
      v[7] = x[0];
    end
    assign o = v;
  end
endinterface
module top (input logic [7:0] x, output logic [7:0] o);
  ifc i(.x);
  assign o = i.o;
endmodule
