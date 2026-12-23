module dut (input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    e = 3'b0;
    r = 3'b0;
    for (int i = 0; i < 3; i++) begin
      e[i] = v[i];
      if (e == 3'b111) r = 3'b1;
    end
    return r;
  endfunction
  assign o = f(d);
endmodule
