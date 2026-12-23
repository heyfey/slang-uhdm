module dut (output logic [7:0] o);
  function automatic logic [7:0] f();
    reg [7:0] m [4];
    logic [7:0] s;
    s = 8'd0;
    foreach (m[i]) begin m[i] = 8'(i); s = s ^ m[i]; end
    return s;
  endfunction
  assign o = f();
endmodule
