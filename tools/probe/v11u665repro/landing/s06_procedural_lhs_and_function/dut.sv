module top #(parameter W = 8)(input logic [31:0] a, output logic [31:0] o, output logic [31:0] p, output logic [31:0] q);
  function automatic logic [31:0] f(input logic [31:0] v);
    return {<<W{v}};
  endfunction
  always_comb begin
    o = {<<W{a}};
    {<<W{p}} = a;
  end
  assign q = f(a);
endmodule
