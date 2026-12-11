module top(output int o);
  typedef int unsigned RT[4];
  function static RT A4();
    for (int i = 0; i < 4; i++) A4[i] = i * 2 + 1;
  endfunction
  localparam int unsigned W[4] = A4();
  function static int unsigned MX(int unsigned SRC[4]);
    MX = 0;
    for (int i = 0; i < 4; i++) begin
      if (SRC[i] > MX) MX = SRC[i];
    end
  endfunction
  function static int unsigned SM(int unsigned SRC[4]);
    SM = 0;
    for (int i = 0; i < 4; i++) SM = SM + SRC[i];
  endfunction
  function static int unsigned FM(int unsigned SRC[4]);
    FM = 9;
    if (SRC[0] == 1) FM = 10;
    else if (SRC[1] == 3) FM = 11;
  endfunction
  function static int unsigned TR(int unsigned SRC[4]);
    TR = (SRC[2] > 4) ? SRC[3] : SRC[0];
  endfunction
  function static int unsigned CS(int unsigned SRC[4]);
    case (SRC[1])
      3: CS = 30;
      default: CS = 40;
    endcase
  endfunction
  localparam int unsigned P0 = MX(W);
  localparam int unsigned P1 = SM(W);
  localparam int unsigned P2 = FM(W);
  localparam int unsigned P3 = TR(W);
  localparam int unsigned P4 = CS(W);
  assign o = P0 + P1 + P2 + P3 + P4;
endmodule
