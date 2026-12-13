package ps;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module dut #(parameter int W = 8,
             parameter logic [7:0] P = 8'b1010_0101,
             parameter ps::s_t S = '{a: 4'h3, b: 4'hC})
            (output logic [31:0] o [8]);
  function automatic [31:0] f_down(input logic [31:0] k);
    integer j; logic [31:0] acc;
    begin
      acc = 0;
      for (j = W - 1; j >= 0; j = j - 1)
        if (P[j]) acc = acc + j;
      f_down = acc + k;
    end
  endfunction
  function automatic [31:0] f_never(input logic [31:0] k);
    integer j; logic [31:0] acc;
    begin
      acc = 0;
      for (j = 5; j < 3; j = j + 1)
        acc = acc + j;
      f_never = acc + k;
    end
  endfunction
  function automatic [31:0] f_inner(input logic [31:0] k);
    logic [31:0] acc;
    begin
      acc = 0;
      for (int j = 0; j < W; j = j + 1)
        if (P[j]) acc = acc + j;
      f_inner = acc + k;
    end
  endfunction
  function automatic [31:0] f_part(input logic [31:0] k);
    if (P[3:0] == 4'h5) f_part = k + 1;
    else f_part = k;
  endfunction
  function automatic [31:0] f_member(input logic [31:0] k);
    if (S.a == 4'h3) f_member = k + 2;
    else f_member = k;
  endfunction
  function automatic [31:0] f_bare(input logic [31:0] k);
    if (W == 8) f_bare = k + 3;
    else f_bare = k;
  endfunction
  function automatic [31:0] f_nest(input logic [31:0] k);
    integer i, j; logic [31:0] acc;
    begin
      acc = 0;
      for (i = 0; i < 2; i = i + 1)
        for (j = 0; j < 2; j = j + 1)
          acc = acc + i + j;
      f_nest = acc + k;
    end
  endfunction
  for (genvar n = 0; n < 2; n++) begin : gen
    logic [31:0] m [7];
    assign m[0] = f_down(n);
    assign m[1] = f_never(n);
    assign m[2] = f_inner(n);
    assign m[3] = f_part(n);
    assign m[4] = f_member(n);
    assign m[5] = f_bare(n);
    assign m[6] = f_nest(n);
  end
  for (genvar i = 0; i < 7; i++) begin : outs
    assign o[i] = gen[1].m[i];
  end
  assign o[7] = f_down(32'd4);
endmodule
module top (output logic [31:0] o0 [8], output logic [31:0] o1 [8]);
  dut u0 (.o(o0));
  dut #(.W(4), .P(8'h0F)) u1 (.o(o1));
endmodule
