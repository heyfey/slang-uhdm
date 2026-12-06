program p;
typedef enum {A, B} e_t;
e_t e;
assign e = B;
endprogram
module top;
p u();
endmodule
