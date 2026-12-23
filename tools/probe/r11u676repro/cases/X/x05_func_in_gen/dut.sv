module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    function automatic logic [7:0] f(input logic [7:0] a);
      logic [7:0] r;
      r = a;
      r[7] = 1'b0;
      return r;
    endfunction
    assign o = f(x);
  end
endmodule
