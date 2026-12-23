module top(output wire [63:0] o);

assign o = $unsigned({longint'(5)});
endmodule
