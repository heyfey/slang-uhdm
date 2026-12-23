module top #(parameter int EN = 1)(input logic [3:0] din, output logic [3:0] q);
  if (EN) begin : gi_
    always_comb begin : pr
      logic tv;
      tv = din[0];
      q = {4{tv}};
    end
  end
endmodule
