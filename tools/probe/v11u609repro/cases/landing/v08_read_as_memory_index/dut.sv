module dut (input logic [7:0] d, output logic [7:0] o);
  logic [7:0] mem [0:7];
  function automatic logic [7:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [7:0] r;
    e = 3'b0;
    e[1:0] = v[1:0];
    r = mem[e];
    return r;
  endfunction
  assign o = f(d);
endmodule
