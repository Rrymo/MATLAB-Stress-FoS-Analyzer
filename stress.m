% Take the number of forces from the user
force = input('How many forces you have?  ');
vec = ones(1,force); % Create vector to save forces

% Loop to enter each force and change it from kN to N
for element_value =1:force
    vec(element_value)=input('enter the force value in KN ');
    vec(element_value)=vec(element_value)*1000;
end

% Ask user for the cross-section shape and calculate the area in mm^2
area_shape = string(input('enter area shape (circle/rectangular) ','s'));
if area_shape == 'circle'
    diametar= input('enter the diametar in mm ');
    area = pi*(diametar/2)^2;
elseif area_shape == 'rectangular'
    dimention1 = input('enter the 1st dimention in mm ');
    dimention2 = input('enter the 2nd dimention in mm ');
    area = dimention1 *dimention2;
end 

% Calculate normal stress in MPa for each force
normal_stress=ones(1,force);
for element_value =1:force
    normal_stress(element_value) = vec(element_value)./area;
end

% Find the maximum stress value
max_stress = max(normal_stress);

% Ask user for material type and calculate Factor of Safety (FoS)
material = string(input('what type of material you have?(Brittle / ductile) ','s'));
fosu=ones(1,force);
fosy=ones(1,force);

if material == 'Brittle'
    % Brittle material has only Ultimate Strength
    Ultimate_Strength = input('what the value of Ultimate Tensile Strength in MPa ');
    for element_value =1:force
        fosu(element_value)= normal_stress(element_value).\Ultimate_Strength;
    end
elseif material == 'ductile'
    % Ductile material has both Yield and Ultimate Strength
    Yield_Strength = input('what the value of Yield Strength in MPa ');
    Ultimate_Strength = input('what the value of Ultimate Tensile Strength in MPa ');
    for element_value =1:force
        fosy(element_value)= normal_stress(element_value).\Yield_Strength;
        fosu(element_value)= normal_stress(element_value).\Ultimate_Strength;
    end
end 

% Create string arrays to save the safety state for each force
statusu = strings(1, force); 
statusy = strings(1, force);

% Loop to check if each section is safe, warning, or unsafe
for i = 1:force
    % Check safety state for Ultimate FoS
    if fosu(i) >= 2.0
        statusu(i) = "SAFE";
    elseif fosu(i) >= 1.2 && fosu(i) < 2.0
        statusu(i) = "WARNING (Near Limit)";
    else
        statusu(i) = "UNSAFE (Failure Risk)";
    end
    
    % Check safety state for Yield FoS
    if fosy(i) >= 2.0
        statusy(i) = "SAFE";
    elseif fosy(i) >= 1.2 && fosy(i) < 2.0
        statusy(i) = "WARNING (Near Limit)";
    else
        statusy(i) = "UNSAFE (Failure Risk)";
    end
end


% Print the final results table in the Command Window
fprintf('\n===================== STRESS & SAFETY REPORT =====================\n');
fprintf('Force (N)\t Normal Stress (MPa)\t Yield FoS\t safity sate \t  Ultimate FoS\t  safity sate\n');
fprintf('-------------------------------------------------------------------------------------------\n');
for i = 1:force
    fprintf('%9.1f \t %19.2f \t %9.2f \t  %-22s \t %12.2f  %-22s\n', vec(i), normal_stress(i), fosy(i),statusy(i), fosu(i),statusu(i));
end
fprintf('-------------------------------------------------------------------------------------------\n');
fprintf('Maximum Stress = %.2f MPa \n', max_stress);
