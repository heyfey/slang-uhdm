// struct member writes
module top(output wire [7:0] out);
  function automatic [7:0] f(input [7:0] a);
    typedef struct packed { logic [3:0] x; logic [3:0] y; } s_t; s_t s; integer i;
    begin
      s.x = a[3:0];
      for (i = 0; i < 2; i = i + 1) s.y = a[7:4] + i;
      f = s;
    end
  endfunction
  assign out = f(8'd5);
endmodule
