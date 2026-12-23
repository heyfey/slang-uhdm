module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  if (EN) begin : g
    always_comb begin
      o = '0;
      o[7] = x[0];
    end
  end
  if (EN) begin : h
    always_comb begin
      o2 = o;
    end
  end
endmodule
