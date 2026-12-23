module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  function automatic logic [2:0] f;
    input logic [7:0] v;
    logic [2:0] e;
    logic [2:0] r;
    e[0] = v[1];
    begin
      r = e;
    end
    return r;
  endfunction
  assign o = f(d);
endmodule
