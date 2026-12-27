module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  for (genvar i = 0; i < 2; i++) begin
    function automatic logic [31:0] f();
      return $bits(a[i])'(i);
    endfunction
    assign a[i] = f();
  end
  assign o = a;
endmodule
