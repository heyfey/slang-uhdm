module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    logic [7:0] v;
    function automatic logic [7:0] f(input logic [7:0] a);
      return a;
    endfunction
    always_comb begin
      v = f(x);
      v[7] = x[0];
    end
    assign o = v;
  end
endmodule
