module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  if (EN) begin : g
    function automatic logic [7:0] f(input logic [7:0] a);
      logic [7:0] r;
      r = a;
      r[7] = 1'b0;
      return r;
    endfunction
    logic [7:0] v;
    always_comb begin
      v = f(x);
      v[0] = 1'b1;
    end
    assign o = v;
  end
endmodule
