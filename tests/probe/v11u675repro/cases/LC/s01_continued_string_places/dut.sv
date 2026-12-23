module top (output logic [7:0] y);
  parameter string S = "first \
second";
  localparam logic [8*12-1:0] V = "abc \
def";
  (* note = "on a \
net" *) wire w;
  string t;
  initial begin
    t = "left \
right";
    $display("shown \
here", y);
    $display(S, V);
  end
  assign y = 8'd1;
endmodule
