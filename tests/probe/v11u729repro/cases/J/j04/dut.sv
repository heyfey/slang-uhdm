module dut (input logic [3:0] x, output logic [7:0] a, b, c, d, e);
  function automatic logic [7:0] f3(input logic [7:0] s);
    logic [7:0] r = s;
    for (int unsigned i = 0; i < 2; ++i) r = r + 8'(i);
    for (int unsigned i = 0; i < 3; ++i) r = r ^ 8'(i);
    for (int unsigned i = 1; i < 4; ++i) r = r + 8'(i);
    return r;
  endfunction
  function automatic logic [7:0] ftypes(input logic [7:0] s);
    logic [7:0] r = s;
    for (int unsigned i = 0; i < 2; ++i) r = r + 8'(i);
    for (int i = 0; i < 2; ++i) r = r + 8'(i);
    for (int unsigned j = 0; j < 2; ++j) r = r + 8'(j);
    for (int unsigned i = 0; i < 2; ++i) r = r + 8'(i);
    return r;
  endfunction
  function automatic logic [7:0] fnest(input logic [7:0] s);
    logic [7:0] r = s;
    for (int unsigned i = 0; i < 2; ++i)
      for (int unsigned j = 0; j < 2; ++j) r = r + 8'(i + j);
    for (int unsigned j = 0; j < 2; ++j)
      for (int unsigned i = 0; i < 2; ++i) r = r + 8'(i + j);
    return r;
  endfunction
  task automatic t(input logic [7:0] s, output logic [7:0] r);
    r = s;
    for (int unsigned i = 0; i < 2; ++i) r = r + 8'(i);
    for (int unsigned i = 0; i < 2; ++i) r = r + 8'(i);
  endtask
  localparam logic [7:0] P = f3(8'd1);
  assign a = f3({4'b0, x}) + P;
  assign b = ftypes({4'b0, x});
  assign c = fnest({4'b0, x});
  always_comb begin
    t({4'b0, x}, d);
  end
  always_comb begin
    e = 8'd0;
    for (int unsigned i = 0; i < 2; ++i) e = e + 8'(i);
    for (int unsigned i = 0; i < 2; ++i) e = e + 8'(i);
  end
endmodule
