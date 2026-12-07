module dut(input logic [7:0] a, input logic [3:0] b, output logic o);
  function automatic logic f(input logic [3:0] x);
    logic [7:0] p;
    logic r;
    r = 1'b0;
    begin
      p[3:0] = x;
      if (p != 8'b0) r = 1'b1;
    end
    return r;
  endfunction
  assign o = f(b);
endmodule
