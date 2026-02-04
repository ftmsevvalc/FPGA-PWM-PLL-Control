`timescale 1ns / 1ps

module pwm_led(
    input  wire clk,        // 100 MHz PLL clock
    output reg  pwm,
    input [9:0] duty_steps
);

    localparam integer STEPS = 500;       // PWM periyodunu böleceğimiz adım sayısı    -Clk period 10ns, Pwm peryod= 5us=5000ns =500clock
    //parameter integer duty_steps=5 ; // %0.2 duty cycle
    //duty_steps= duty_cycle / 0.2 ;
   
    localparam integer CLKS_PER_PWM_STEP = 1 ; // 1 adım = 1 clock = 10ns
    //reg [7:0] duty_cycle = 8'h00;
    reg [12:0] clk_counter = 0;  // Clock sayacı (0..CLKS_PER_STEP-1)
    reg [9:0] step_counter = 0;  
    
always @(posedge clk) begin
    if(clk_counter == CLKS_PER_PWM_STEP - 1) begin
        clk_counter <= 0;
        
        // Bir adım tamamlandı, adım sayacını artır
        if(step_counter == STEPS - 1)
            step_counter <= 0;
        else
            step_counter <= step_counter + 1;
    end
    else begin
        clk_counter <= clk_counter + 1;
    end
end

// PWM çıkışı - adım sayacına göre
always @(posedge clk) begin
    if(step_counter < duty_steps)  
        pwm <= 1'b1;
    else
        pwm <= 1'b0;
end

endmodule


